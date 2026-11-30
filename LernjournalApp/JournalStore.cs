namespace LernjournalApp;

public sealed class JournalUser
{
    public int Id { get; set; }
    public string Username { get; set; } = string.Empty;
    public string Email { get; set; } = string.Empty;
    public string? Name { get; set; }
    public int Role { get; set; }
    public int? FachpersonId { get; set; }
    public DateTime DateCreated { get; set; }
    public ICollection<Journal> Journals { get; set; } = new List<Journal>();
}

public sealed class Journal
{
    public int Id { get; set; }
    public int OwnerId { get; set; }
    public DateTime DateCreated { get; set; }
    public JournalUser User { get; set; } = null!;
    public ICollection<JournalEntry> Entries { get; set; } = new List<JournalEntry>();
}

public sealed class JournalEntry
{
    public int Id { get; set; }
    public int JournalId { get; set; }
    public string Title { get; set; } = string.Empty;
    public string Entry { get; set; } = string.Empty;
    public DateTime DateCreated { get; set; }
    public Journal Journal { get; set; } = null!;
}