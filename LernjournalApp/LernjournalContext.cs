using Microsoft.EntityFrameworkCore;

namespace LernjournalApp;

public sealed class LernjournalContext(
    DbContextOptions<LernjournalContext> options) : DbContext(options)
{
    public DbSet<JournalUser> Users => Set<JournalUser>();
    public DbSet<Journal> Journals => Set<Journal>();
    public DbSet<JournalEntry> JournalEntries => Set<JournalEntry>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<JournalUser>(entity =>
        {
            entity.ToTable("Users");
            entity.HasKey(user => user.Id);
            entity.Property(user => user.Username).HasMaxLength(255).IsRequired();
            entity.Property(user => user.Email).HasMaxLength(255).IsRequired();
            entity.Property(user => user.Name).HasMaxLength(255);
            entity.Property(user => user.DateCreated)
                .HasColumnType("timestamp")
                .HasDefaultValueSql("CURRENT_TIMESTAMP");
            entity.HasIndex(user => user.Username).IsUnique();
            entity.HasIndex(user => user.Email).IsUnique();
        });

        modelBuilder.Entity<Journal>(entity =>
        {
            entity.ToTable("Journal");
            entity.HasKey(journal => journal.Id);
            entity.Property(journal => journal.OwnerId).HasColumnName("OwnerID");
            entity.Property(journal => journal.DateCreated)
                .HasColumnType("timestamp")
                .HasDefaultValueSql("CURRENT_TIMESTAMP");
            entity.HasOne(journal => journal.User)
                .WithMany(user => user.Journals)
                .HasForeignKey(journal => journal.OwnerId)
                .OnDelete(DeleteBehavior.Cascade);
        });

        modelBuilder.Entity<JournalEntry>(entity =>
        {
            entity.ToTable("JournalEntries");
            entity.HasKey(entry => entry.Id);
            entity.Property(entry => entry.Title).HasMaxLength(255).IsRequired();
            entity.Property(entry => entry.Entry).HasColumnType("mediumtext");
            entity.Property(entry => entry.DateCreated)
                .HasColumnType("timestamp")
                .HasDefaultValueSql("CURRENT_TIMESTAMP");
            entity.HasOne(entry => entry.Journal)
                .WithMany(journal => journal.Entries)
                .HasForeignKey(entry => entry.JournalId)
                .OnDelete(DeleteBehavior.Cascade);
        });
    }
}