class Api::V1::ProfilesController < ApplicationController
    # ApplicationController already handles JWT & sets @current_user
  
    # GET /api/v1/profile
    def show
      render json: UserSerializer.new(@current_user).serializable_hash[:data][:attributes],
             status: :ok
    end
  
    # PUT /api/v1/profile/update
    def update
      profile = @current_user.user_profile
  
      if profile.update(profile_params)
        render json: {
          message: "Profile updated successfully",
          profile: UserProfileSerializer.new(profile).serializable_hash[:data][:attributes]
        }, status: :ok
      else
        render json: { errors: profile.errors.full_messages }, status: :unprocessable_entity
      end
    end
  
    private
  
    def profile_params
      params.permit(:phone, :address, :city, :state, :country, :zipcode)
    end
  end
  