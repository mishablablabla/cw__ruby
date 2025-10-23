class FileBatchEnumerator
  include Enumerable

  def initialize(filepath, batch_size)
    @filepath = filepath
    @batch_size = batch_size
  end

  def each
    return enum_for(:each) unless block_given?

    File.open(@filepath, 'r') do |file|
      batch = []
      
      file.each_line do |line|
        batch << line.chomp
        
        if batch.size == @batch_size
          yield batch
          batch = []
        end
      end
      
      yield batch unless batch.empty?
    end
  end

  def next
    @iterator ||= each
    @iterator.next
  end

  def rewind
    @iterator = nil
  end
end

enumerator = FileBatchEnumerator.new('file.txt', 3)

# enumerator.each do |batch|
#     puts "Processing batch (#{batch.size} lines):"
#     puts batch
#     puts "---"
# end

# варіант 2 - ручне ітерування
# loop do
#   batch = enumerator.next
#   puts "Manual batch: #{batch.inspect}"
# end

# # варіант 3 - методи Enumerable
first_three = enumerator.take(3)
p first_three