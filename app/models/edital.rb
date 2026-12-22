# app/models/edital.rb
class Edital < ApplicationRecord
  has_many :infracoes, class_name: 'Infracao', dependent: :destroy

  has_one_attached :arquivo_pdf

  validates :arquivo_nome, :data_publicacao, :tipo, :arquivo_hash, presence: true
  validates :arquivo_hash, uniqueness: true
  validate :validar_arquivo_pdf

  private

  def validar_arquivo_pdf
    return unless arquivo_pdf.attached?

    unless arquivo_pdf.content_type == "application/pdf"
      errors.add(:arquivo_pdf, "deve estar no formato PDF")
    end

    if arquivo_pdf.byte_size > 15.megabytes
      errors.add(:arquivo_pdf, "deve ter no máximo 15 MB")
    end
  end
end
