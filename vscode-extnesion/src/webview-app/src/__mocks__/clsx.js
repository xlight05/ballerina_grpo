module.exports = function clsx(...args) {
  return args.filter(Boolean).join(' ');
};