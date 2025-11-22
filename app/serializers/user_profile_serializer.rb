class UserProfileSerializer
    include JSONAPI::Serializer
  
    attributes :phone, :address, :city, :state, :country, :zipcode
end
  