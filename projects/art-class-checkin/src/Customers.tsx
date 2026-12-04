import { useEffect, useRef, useState, type FormEvent } from "react";
import { Field } from "./components";
import { request, RequestError } from "./api";
import type { CustomerSearchResult, SaveResult, StudioPerson } from "./types";

interface Props {
  admin: boolean;
  disabled: boolean;
  save: (action: string, input: unknown) => Promise<SaveResult>;
  onError: (error: unknown) => void;
}

export function Customers({ admin, disabled, save, onError }: Props) {
  const [query, setQuery] = useState("");
  const [result, setResult] = useState<CustomerSearchResult | null>(null);
  const [searching, setSearching] = useState(false);
  const [members, setMembers] = useState<StudioPerson[]>([]);
  const [saving, setSaving] = useState(false);
  const searchVersion = useRef(0);
  const submitting = useRef(false);
  const addCustomer = useRef<HTMLDetailsElement>(null);
  useEffect(
    () => () => {
      ++searchVersion.current;
    },
    [],
  );

  async function search(term: string) {
    const version = ++searchVersion.current;
    setResult(null);
    setSearching(true);
    try {
      const response = await request<CustomerSearchResult>(
        "/api/customers/search",
        {
          method: "POST",
          body: JSON.stringify({ query: term }),
        },
      );
      if (version === searchVersion.current) setResult(response);
    } catch (error) {
      if (version === searchVersion.current) onError(error);
    } finally {
      if (version === searchVersion.current) setSearching(false);
    }
  }

  async function create(event: FormEvent<HTMLFormElement>, household: boolean) {
    event.preventDefault();
    if (submitting.current || disabled) return;
    submitting.current = true;
    setSaving(true);
    const form = event.currentTarget;
    const fields = new FormData(form);
    const name = String(fields.get("name") ?? "").trim();
    const version = searchVersion.current;
    try {
      if (household) {
        await save("household.create", {
          name,
          personIds: members.map((p) => p.id),
        });
        setMembers([]);
      } else {
        await save("customer.create", {
          name,
          phone: String(fields.get("phone") ?? ""),
        });
        if (addCustomer.current) addCustomer.current.open = false;
      }
      form.reset();
      if (version === searchVersion.current) {
        const term = household ? query.trim() : name.slice(0, 100);
        setQuery(term);
        if (term) await search(term);
        else setResult(null);
      }
    } catch (error) {
      // The app's pending-save banner retains the original operation ID for a retry.
      if (error instanceof RequestError && error.uncertain) {
        form.reset();
        if (household) setMembers([]);
      }
    } finally {
      submitting.current = false;
      setSaving(false);
    }
  }

  const busy = saving || disabled;
  return (
    <>
      <section className="page-heading">
        <h2>Customers</h2>
      </section>
      <form
        className="customer-search"
        onSubmit={(e) => {
          e.preventDefault();
          void search(query.trim());
        }}
      >
        <Field
          label="Search by name or phone"
          hint="Use a name, part of a name, or at least four phone digits."
        >
          <input
            type="search"
            autoComplete="off"
            maxLength={100}
            required
            value={query}
            onChange={(e) => {
              ++searchVersion.current;
              setQuery(e.target.value);
              setResult(null);
              setSearching(false);
            }}
          />
        </Field>
        <button
          className="primary"
          disabled={searching || saving || !query.trim()}
        >
          Search customers
        </button>
      </form>
      <p role="status" className="hint">
        {searching
          ? "Searching…"
          : result?.hasMore
            ? "Showing the first 25 matches. Refine your search."
            : result && !result.people.length
              ? "No customers found."
              : ""}
      </p>
      {result && result.people.length > 0 && (
        <ul className="customer-list" aria-label="Matching customers">
          {result.people.map((person) => (
            <li key={person.id} className="staff-row">
              <span>
                <strong>{person.name}</strong>
                <small>
                  {[
                    person.student && "Class student",
                    person.pickupContact && "Pickup contact",
                    !person.student &&
                      !person.pickupContact &&
                      "Studio customer",
                    person.phone,
                  ]
                    .filter(Boolean)
                    .join(" · ")}
                </small>
                {person.households.length > 0 && (
                  <small>Households · {person.households.join(", ")}</small>
                )}
              </span>
              {admin && (
                <button
                  type="button"
                  disabled={
                    busy ||
                    members.length >= 50 ||
                    members.some((p) => p.id === person.id)
                  }
                  aria-label={"Select " + person.name + " for household"}
                  onClick={() =>
                    setMembers((selected) => [...selected, person])
                  }
                >
                  {members.some((p) => p.id === person.id)
                    ? "Selected"
                    : "Select for household"}
                </button>
              )}
            </li>
          ))}
        </ul>
      )}
      {admin && members.length > 0 && (
        <form
          className="detail-card customer-editor"
          onSubmit={(e) => void create(e, true)}
        >
          <h3>New household</h3>
          <p>
            Search for each member to add them here. Manage pickup authorization
            separately in Students.
          </p>
          <ul className="customer-list" aria-label="Selected household members">
            {members.map((p) => (
              <li key={p.id} className="staff-row">
                <span>{p.name}</span>
                <button
                  type="button"
                  className="text-button"
                  disabled={busy}
                  aria-label={"Remove " + p.name}
                  onClick={() =>
                    setMembers((selected) =>
                      selected.filter((m) => m.id !== p.id),
                    )
                  }
                >
                  Remove
                </button>
              </li>
            ))}
          </ul>
          <Field label="Household name">
            <input name="name" required maxLength={160} autoComplete="off" />
          </Field>
          <button className="primary" disabled={busy}>
            Create household
          </button>
        </form>
      )}
      {admin && (
        <details ref={addCustomer} className="detail-card customer-editor">
          <summary>Add a customer</summary>
          <form onSubmit={(e) => void create(e, false)}>
            <p>Search for an existing person before creating a record.</p>
            <Field label="Customer name">
              <input name="name" required maxLength={160} autoComplete="off" />
            </Field>
            <Field label="Phone (optional)">
              <input
                name="phone"
                type="tel"
                maxLength={60}
                autoComplete="off"
              />
            </Field>
            <button disabled={busy}>Create customer</button>
          </form>
        </details>
      )}
    </>
  );
}
