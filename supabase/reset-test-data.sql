-- Zet de database terug naar de startsituatie, bijvoorbeeld na een testronde.
--
-- LET OP: dit verwijdert ALLE website-inhoud, activiteiten, afspraken, sponsoren,
-- inkomsten, uitgaven en SumUp-transacties. Dit kan niet ongedaan worden gemaakt.
-- Beheerdersaccounts blijven bestaan.
--
-- Gebruik:
-- 1. Supabase-dashboard > SQL Editor > New query > dit bestand plakken > Run.
-- 2. Voer daarna seed.sql uit om de startgegevens terug te zetten.
-- 3. (Optioneel) Verwijder testbeheerders onder Authentication > Users.
--    Hun rij in de tabel beheerder verdwijnt dan vanzelf.

truncate table
  public.website_inhoud,
  public.activiteit,
  public.afspraak,
  public.sponsor,
  public.financiele_transactie,
  public.sumup_transactie
restart identity;
