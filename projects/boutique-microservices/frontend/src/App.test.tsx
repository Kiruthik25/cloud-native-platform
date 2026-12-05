import React from 'react';
import { render, screen } from '@testing-library/react';
import App from './App';
import { productService } from './services/productService';

// Jest 27 cannot resolve the react-router/dom package export.
jest.mock('react-router-dom', () => jest.requireActual('react-router'));
jest.mock('./services/api', () => ({}));
jest.mock('./services/productService', () => ({
  productService: { getAll: jest.fn() },
}));

test('renders the storefront navigation', async () => {
  jest.spyOn(productService, 'getAll').mockResolvedValue([]);
  render(<App />);
  const productsLink = await screen.findByRole('link', { name: 'Products' });
  expect(productsLink).toHaveAttribute('href', '/products');
});
