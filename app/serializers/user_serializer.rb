class UserSerializer
    include JSONAPI::Serializer
  
    attributes :id, :name, :email, :role
  
    attribute :profile do |user|
      UserProfileSerializer.new(user.user_profile).serializable_hash[:data][:attributes]
    end
  end
  