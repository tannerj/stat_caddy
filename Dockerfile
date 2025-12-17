FROM ruby:3.3


# Install system dependencies
RUN apt-get update -qq && apt-get install -y \
build-essential \
libpq-dev \
nodejs \
npm \
&& rm -rf /var/lib/apt/lists/*

RUN npm install --global yarn

# Set working directory
WORKDIR /app


# Install gems
COPY Gemfile Gemfile.lock ./
RUN bundle install


# Copy the rest of the application
COPY . .


# Expose Rails port
EXPOSE 3000


# Default command (can be overridden by docker-compose)
CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0", "-p", "3000"]
