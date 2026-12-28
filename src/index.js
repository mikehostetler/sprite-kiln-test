export function slots(jobs, capacity) {
  if (!Number.isSafeInteger(capacity) || capacity < 0) {
    throw new RangeError("Capacity must be a nonnegative integer");
  }
  return jobs.slice(0, capacity);
}
